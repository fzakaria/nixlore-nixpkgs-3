From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chit: init at 0.1.12
Date: Tue, 14 May 2019 00:18:37 +0000
Message-ID: <61428.r236976637@nixpkgs.nixlore.dev>
In-Reply-To: <61428@nixpkgs.nixlore.dev>
References: <61428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61428#pullrequestreview-236976637
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested that in works, expression looks right.

```
❯ ./result/bin/chit -c idna 
Searching for idna...
─idna─────────────────────────────────────────
IDNA (Internationalizing Domain Names in Appli
cations) and Punycode.

Rating: 🌟 🌟 🌟 🌟 🌟 
Total downloads: 4674560
Recent downloads: 781830
Latest version: 0.1.5 (2018-07-06)
Docs: None specified in Cargo.toml
Repository: https://github.com/servo/rust-url/
Crates.io: https://crates.io/crates/idna
License: MIT/Apache-2.0
Alternatives: None listed - Know one? Make a PR!
Keywords: 
Categories: 
Owner: Simon Sapin
──────────────────────────────────────────────
```

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
