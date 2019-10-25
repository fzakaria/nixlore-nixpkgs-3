From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arion package build failure on Mac Os X ("OSError: AF_UNIX path too long" error when building docker)
Date: Fri, 25 Oct 2019 19:23:00 +0000
Message-ID: <71993.c546480978@nixpkgs.nixlore.dev>
In-Reply-To: <71993@nixpkgs.nixlore.dev>
References: <71993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71993#issuecomment-546480978
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, this is a darwin related issue @NixOS/darwin-maintainers 

i think the fix might be _allowLocalNetworking = true; or something to that effect. I'll have to check after work

Thanks for submitting a ticket though :)
