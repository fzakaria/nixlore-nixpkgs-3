From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: init at 7.200.1b
Date: Wed, 06 Jul 2016 19:06:07 +0000
Message-ID: <16158.c230872939@nixpkgs.nixlore.dev>
In-Reply-To: <16158@nixpkgs.nixlore.dev>
References: <16158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16158#issuecomment-230872939
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. The superlu dependency seems to choke on openblas, so `openblasCompat` might be the better choice actually...
