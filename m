From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 3
Date: Thu, 06 Oct 2016 12:45:37 +0000
Message-ID: <19253.c251950793@nixpkgs.nixlore.dev>
In-Reply-To: <19253@nixpkgs.nixlore.dev>
References: <19253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19253#issuecomment-251950793
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc We can skip the openssh issue IMHO. We are vulnerable but it's just a denial of service, nothing critical. We can wait until the next patch or major release or for a CVE if there's a bigger issue hidden underneath. I'll monitor the Fedora issue.
