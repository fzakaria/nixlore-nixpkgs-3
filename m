From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cacert` package does not provide the CAcert root certificate
Date: Sat, 05 Apr 2014 19:33:12 +0000
Message-ID: <1429.c39648545@nixpkgs.nixlore.dev>
In-Reply-To: <1429@nixpkgs.nixlore.dev>
References: <1429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1429#issuecomment-39648545
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I don't want to get into the business of having to decide which CAs can be trusted. That's why we're using the Mozilla certificates, let them do the hard work :-)
