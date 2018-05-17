From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul: 0.8 -> 0.10
Date: Thu, 17 May 2018 20:42:12 +0000
Message-ID: <39317.c390004633@nixpkgs.nixlore.dev>
In-Reply-To: <39317@nixpkgs.nixlore.dev>
References: <39317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39317#issuecomment-390004633
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji: yes, this has been proposed before. Honestly, I think this PR:

- yields faster compile times.
- shares build products with other Rust software installed on the system.
- stress-tests Carnix, which will get NixOS an awesome Rust ecosystem in the future (we're not 100% there yet, but thanks to the various crates already using Carnix, Carnix itself has made huge progress).
