From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.gradio
Date: Sun, 27 Dec 2026 23:33:33 +0000
Message-ID: <607331.c8133285267@nixpkgs.nixlore.dev>
In-Reply-To: <607331@nixpkgs.nixlore.dev>
References: <607331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607331#issuecomment-8133285267
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradio having flaky tests is nothing new. Reading the test this is both a integration and a pinning test, and it is the pinning that proves flaky. Disabling it should be okay
