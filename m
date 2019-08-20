From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeoffice: init at 966
Date: Tue, 20 Aug 2019 23:37:30 +0000
Message-ID: <67105.c523235953@nixpkgs.nixlore.dev>
In-Reply-To: <67105@nixpkgs.nixlore.dev>
References: <67105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67105#issuecomment-523235953
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They need to match the `WM_CLASS` property of a window. You can find it out by running `nix run -f '<nixpkgs>' xorg.xprop -c xprop WM_CLASS` and clicking the window in question.
