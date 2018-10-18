From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dde-polkit-agent: init at 0.2.1; dpa-ext-gnomekeyring: init at 0.1.0
Date: Thu, 18 Oct 2018 10:04:49 +0000
Message-ID: <48576.c430951572@nixpkgs.nixlore.dev>
In-Reply-To: <48576@nixpkgs.nixlore.dev>
References: <48576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48576#issuecomment-430951572
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I think it is ok now. It seems that `grahamcofborg-eval` was failing because of `libgnome_keyring3`. After replacing it by `gnome3.libgnome-keyring` it succeeds.
