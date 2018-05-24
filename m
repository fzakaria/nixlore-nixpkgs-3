From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failed to run matrix-synapse tests
Date: Thu, 24 May 2018 17:34:09 +0000
Message-ID: <41038.c391797820@nixpkgs.nixlore.dev>
In-Reply-To: <41038@nixpkgs.nixlore.dev>
References: <41038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41038#issuecomment-391797820
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this on my local machine. Test runs fine on ofborg as well. Maybe a timing issue/race condition. Will try to make the test more robust.
