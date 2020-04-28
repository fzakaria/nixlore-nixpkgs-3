From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: service doesn't start when enableStartTLSAuto is set to false
Date: Tue, 28 Apr 2020 09:37:31 +0000
Message-ID: <86160.c620494790@nixpkgs.nixlore.dev>
In-Reply-To: <86160@nixpkgs.nixlore.dev>
References: <86160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86160#issuecomment-620494790
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting this! I've fixed this on master and will backport the fix to 20.03 and 19.09.
