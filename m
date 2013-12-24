From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change pmount download address and add platforms
Date: Tue, 24 Dec 2013 09:55:17 +0000
Message-ID: <1406.c31165776@nixpkgs.nixlore.dev>
In-Reply-To: <1406@nixpkgs.nixlore.dev>
References: <1406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1406#issuecomment-31165776
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to master.

Maybe I'm ignorant, but I don't think using HTTPS is needed; the download is protected with a sha256 hash. And if HTTPS is (slightly) better, we have tons of URLs to update :-)
