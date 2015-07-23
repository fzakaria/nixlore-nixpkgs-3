From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update ocaml to 4.02.1
Date: Thu, 23 Jul 2015 18:05:13 +0000
Message-ID: <8931.c124188622@nixpkgs.nixlore.dev>
In-Reply-To: <8931@nixpkgs.nixlore.dev>
References: <8931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8931#issuecomment-124188622
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve merged three of your patches in 55ad2d21508333ec21171ceb9e7a16ac3baa6f32 5342e2a598e58a658296de883331048e2329d08a and d1e6f055fe01e3e13a6ba603dd815da2a4d991c8. Thank you.

About `ocaml-mode`, I can’t reproduce the error you report (on linux).

About your last patch, I am not convinced that it is the right thing to do. By the way, the following packages build properly with OCaml 4.02: bolt, ocaml_optcomp, eliom, ocpBuild, ocpIndent, ocp-index, ulex, ocsigen_deriving, js_of_ocaml, vg, ojquery, acgtk. What issue do you encounter with them?
