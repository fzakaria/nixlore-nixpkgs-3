From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaged versions of Python modules hypothesis and typing are incompatible
Date: Sat, 05 Oct 2019 01:30:34 +0000
Message-ID: <70431.c538604856@nixpkgs.nixlore.dev>
In-Reply-To: <70431@nixpkgs.nixlore.dev>
References: <70431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70431#issuecomment-538604856
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newer Hypothesis requires a newer attrs (19.2.0) and breaks the pytest test suite somehow, fwiw.
