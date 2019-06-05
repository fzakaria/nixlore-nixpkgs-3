From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Darwin GL Experiments
Date: Wed, 05 Jun 2019 12:09:44 +0000
Message-ID: <62715.c499056536@nixpkgs.nixlore.dev>
In-Reply-To: <62715@nixpkgs.nixlore.dev>
References: <62715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62715#issuecomment-499056536
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval fails.

On `glxinfo` - maybe we want to put it into a separate output? The reason being `glxinfo` is very often used by various applications but other demo apps aren't that needed and eat up space.
