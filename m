From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New package: nltk data?
Date: Wed, 20 Feb 2019 16:05:10 +0000
Message-ID: <56094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56094
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reading the derivation for the Python NLP module NLTK, I came across these lines: 

https://github.com/NixOS/nixpkgs/blob/44aca430c3745c8a5de75afc7b170f5dc0e21bd0/pkgs/development/python-modules/nltk/default.nix#L16

Wouldn't it be nice to be able to run the tests (and actually use the NLTK), by installing the data, as well? Contrary to the comments in the above link, I suspect there's nothing terribly magic about the NLTK downloader. It seems to just pull packages from [this GitHub repo](https://github.com/nltk/nltk_data) and unzip them. 

I'm really new to Nix, so this might be out of my league, but could someone else help me with this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56094
