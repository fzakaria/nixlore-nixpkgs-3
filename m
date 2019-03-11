From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: usability: django, pytest-pythonpath; unhelpful test-time dependency management
Date: Mon, 11 Mar 2019 06:58:14 +0000
Message-ID: <57265.c471425144@nixpkgs.nixlore.dev>
In-Reply-To: <57265@nixpkgs.nixlore.dev>
References: <57265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57265#issuecomment-471425144
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a package requires certain test dependencies, but does not declare them, then indeed you'll get errors. Nothing we can do about this.
