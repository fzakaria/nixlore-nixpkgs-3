From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd failure
Date: Sat, 16 Mar 2013 07:16:35 +0000
Message-ID: <379.c15000784@nixpkgs.nixlore.dev>
In-Reply-To: <379@nixpkgs.nixlore.dev>
References: <379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379#issuecomment-15000784
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! @vcunat you were right! With `PYTHONPATH= wicd-client` I get the same error, so this should be easy to fix...
