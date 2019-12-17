From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Tue, 17 Dec 2019 10:27:41 +0000
Message-ID: <72828.c566480848@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-566480848
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, do you guys see any downside of not inlineing larger tests suits?
I think that placing the test code into a dedicated python file and then reading it into the test string can provide a better experience with regards to python specific content assist tools like auto-formatting, making the whole process of writing tests more pleasant over all.
