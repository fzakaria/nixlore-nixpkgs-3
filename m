From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: keep wrapper's WM_CLASS consistent with unwrapped binary
Date: Sat, 11 Aug 2018 22:44:42 +0000
Message-ID: <44909.c412306256@nixpkgs.nixlore.dev>
In-Reply-To: <44909@nixpkgs.nixlore.dev>
References: <44909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44909#issuecomment-412306256
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be a more general issue beyond zathura. Is it better to change wrapProgram to not rename binary?

Ahh I see it's difficult... https://github.com/NixOS/nixpkgs/commit/9deb7f8aae431ed7725cfaa13edf8645d19d91f2#diff-9b66ee4614cafec580d4df291629ef47 https://github.com/NixOS/nixpkgs/commit/76f4eb5f93451b6300e42f775c4a63adbb7f4986#diff-9b66ee4614cafec580d4df291629ef47
