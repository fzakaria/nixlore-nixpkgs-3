From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm: rename unofficial package into proglodyte-wasm
Date: Sun, 14 Oct 2018 11:34:06 +0000
Message-ID: <44962.c429619042@nixpkgs.nixlore.dev>
In-Reply-To: <44962@nixpkgs.nixlore.dev>
References: <44962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44962#issuecomment-429619042
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Up. Does that sound good to you? (we already missed the 18.09 branch-off)

 *  Alias `wasm` to `proglodyte-wasm`
 *  After 19.03 branch-off, remove the `wasm` alias
 *  After 19.09 branch-off, add a `wasm` alias to `ocamlPackages.wasm`
