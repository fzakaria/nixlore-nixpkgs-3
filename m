From: "andreabedini" <andreabedini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Mon, 30 Jul 2018 02:18:10 +0000
Message-ID: <43972.c408728355@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#issuecomment-408728355
X-GitHub-Login: andreabedini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `aws-sam-cli` which relies on `aws-sam-translator == 1.6.0` (which this PR updates to 1.6.1). Since I contributed the initial derivation for aws-sam-cli, I'm keen to fix the build but ... how?
