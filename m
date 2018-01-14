From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Sun, 14 Jan 2018 21:13:49 +0000
Message-ID: <33675.c357542949@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357542949
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you add `vincenty` to `propagatedBuildInputs`, @f-breidenstein? I think the dependency was removed in 2016: https://github.com/home-assistant/home-assistant/commit/4b0df51b4088c64f1a647f838697d8656b43cf32
