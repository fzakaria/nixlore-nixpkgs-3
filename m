From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.mailman has unresolved dependency on urllib3
Date: Tue, 04 Feb 2020 13:41:07 +0000
Message-ID: <79222.c581914332@nixpkgs.nixlore.dev>
In-Reply-To: <79222@nixpkgs.nixlore.dev>
References: <79222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79222#issuecomment-581914332
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mailman-web` has the same problem. It depends on `urllib3`, but the required store path in the generated wrapper is wrong.
