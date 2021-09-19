From: "Programmerino" <Programmerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: howdy Windows Hello face recognition on linux
Date: Sun, 19 Sep 2021 19:30:05 +0000
Message-ID: <76928.c922524299@nixpkgs.nixlore.dev>
In-Reply-To: <76928@nixpkgs.nixlore.dev>
References: <76928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76928#issuecomment-922524299
X-GitHub-Login: Programmerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's more complicated than just having IR. The iPhone is able to do it because it has a dot projector that it can use in conjunction with the IR sensor to calculate depth, but it doesn't seem like something similar has been implemented for computers yet which essentially just means the IR sensor is slightly better in low-light conditions (as far as I know).
