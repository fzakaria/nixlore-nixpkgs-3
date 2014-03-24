From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Mon, 24 Mar 2014 18:06:56 +0000
Message-ID: <2020.c38479315@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38479315
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Infinality doesn't implement a new filter algorithm, it just lets you adjust the parameters to the existing one. Freetype already ships with three presets ("default", "light", and "legacy"). Infinality merely lets you customize the default filter parameters, it doesn't implement a new algorithm. I'm not a lawyer, but that can't be enough to circumvent the patent.
