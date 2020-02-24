From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Mon, 24 Feb 2020 00:29:28 +0000
Message-ID: <80808.c590135486@nixpkgs.nixlore.dev>
In-Reply-To: <80808@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#issuecomment-590135486
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for now, I would just do the `pythonImportsCheck` on expressions that you're not testing. Eventually we will be able to do tests + pythonImportsCheck
