From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.8.0 -> 4.8.1
Date: Sun, 20 Dec 2026 22:14:12 +0000
Message-ID: <605166.c7895593449@nixpkgs.nixlore.dev>
In-Reply-To: <605166@nixpkgs.nixlore.dev>
References: <605166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605166#issuecomment-7895593449
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220221412.fck-3ZxD6li3pP_-c5MXekML3AviYVaYS30sFAkaRf8@z>

> unsure how I'm supposed to run this since he just edited the migrations :. Guess I'll hand-apply the extras? :\

There is also a new migration 0262, I think that should handle the upgrade. At least for `cascade_change_qu_id_stock`, I'm not sure about `cascade_change_qu_id_stock2`.

Regardless, I'm not sure there's much we can do here :/
