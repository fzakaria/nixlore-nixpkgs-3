From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow-bin build fails
Date: Wed, 04 Dec 2019 20:30:26 +0000
Message-ID: <73703.c561825841@nixpkgs.nixlore.dev>
In-Reply-To: <73703@nixpkgs.nixlore.dev>
References: <73703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73703#issuecomment-561825841
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

although, having to do overrides to get old versions does usually cause a rebuild. I ran into a runtime issue with the tensorflow-1.15 package (not sure if issue with 1.15 in general, or just our build), and had to revert it back to when 1.14 still built...
