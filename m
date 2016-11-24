From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build rustc{Beta,Unstable} on Hydra?
Date: Thu, 24 Nov 2016 17:18:44 +0000
Message-ID: <18111.c262820800@nixpkgs.nixlore.dev>
In-Reply-To: <18111@nixpkgs.nixlore.dev>
References: <18111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18111#issuecomment-262820800
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking public APIs is hostile, closing this issue with a unilateral "so we should just get rid of beta and unstable." is hostile. The whole point of nixpkgs going through hydra is binary distribution, saving Fractalide and Nixpkgs users 4~5 hours of compilation, most of the interesting features for complex projects like Fractalide are in rustUnstable. I've just contracted people to fix *this* very problem.
