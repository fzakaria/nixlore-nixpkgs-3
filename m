From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rlp: revert to working 0.6.0
Date: Mon, 25 Jun 2018 09:25:31 +0000
Message-ID: <42556.c399889072@nixpkgs.nixlore.dev>
In-Reply-To: <42556@nixpkgs.nixlore.dev>
References: <42556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42556#issuecomment-399889072
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it does build. It doesn’t start from `result/bin`, but I assume that is because Qt is shit and needs to be in the system closure.
