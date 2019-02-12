From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compiler-rt-7.0.1 fails to compile on darwin
Date: Tue, 12 Feb 2019 18:41:39 +0000
Message-ID: <55655.c462882212@nixpkgs.nixlore.dev>
In-Reply-To: <55655@nixpkgs.nixlore.dev>
References: <55655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55655#issuecomment-462882212
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clock_gettime should be fixed once we bump the minimum macOS version to 10.12 which is the first libSystem to have that symbol. Patching is a possibility but I'm not thinking this is critical enough for that.
