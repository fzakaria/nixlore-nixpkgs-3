From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Thu, 14 Jan 2016 18:50:24 +0000
Message-ID: <10950.c171736763@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-171736763
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, there is one leftover `libstdc++` that I see -- try https://github.com/abbradar/nixpkgs/commit/5a005207c119d8bd81c3f067de80367b3d4540ac, please (use it combined with the previous patch).

EDIT: changed URL to the correct patch.
