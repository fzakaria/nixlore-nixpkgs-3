From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Tue, 25 Sep 2018 23:36:05 +0000
Message-ID: <34444.c424536169@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-424536169
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! We can replace `platforms.unix` with `systems.doubles.unix` on that line to fix it. However, may we express it in a non-legacy way?
