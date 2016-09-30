From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bean-add: init at 76945c320e6f028223e4420956c80c421c4fe74a
Date: Fri, 30 Sep 2016 08:06:03 +0000
Message-ID: <19083.c250684797@nixpkgs.nixlore.dev>
In-Reply-To: <19083@nixpkgs.nixlore.dev>
References: <19083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19083#issuecomment-250684797
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having `python` in `buildInputs`, calling `wrapPythonPrograms` without arguments still yields a defect interpreter path. :cry:
