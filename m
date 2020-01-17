From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedrive: 2.3.12 -> 2.3.13
Date: Fri, 17 Jan 2020 14:20:31 +0000
Message-ID: <77854.c575644708@nixpkgs.nixlore.dev>
In-Reply-To: <77854@nixpkgs.nixlore.dev>
References: <77854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77854#issuecomment-575644708
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar No worries, shall I take you out of the maintainers list as part of the version bump?

@alyssais & @SRGOM I'm thinking I should remove the module stuff from this PR and we should just go with #77734, sound good?

If so, would be great if you could maybe add the `cfg.package` stuff to your PR @SRGOM to better enable alternate package versions to be used etc.
