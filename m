From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: init at v1.2.0
Date: Thu, 02 Apr 2020 17:55:49 +0000
Message-ID: <83905.c608011797@nixpkgs.nixlore.dev>
In-Reply-To: <83905@nixpkgs.nixlore.dev>
References: <83905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83905#issuecomment-608011797
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Future packaging opportunity?

I'm very much happy to to this in the future (though this service is the `core` so prerequisite for the others).

Maybe not ursadb-cli (I've noticed python package maintainers don't like too niche packages due to maintenance burden), but certainly mquery (right now the only supported installation method is docker, which is very meh).
