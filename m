From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Mon, 16 Dec 2019 10:43:04 +0000
Message-ID: <75561.c566006128@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-566006128
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`quartus/bin/jtagconfig` works, `quartus/bin/quartus` obviously does, `quartus/sopc_builder/bin/qsys-edit` is OK. Any others I should check?

`modelsim_ase/bin/vsim` exits with `Read failure in vlm process`. I assume I also have to set-up some licensing things to run this directly, since it works when launched from the main UI.
