From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb service: Add test case and fix default storage engine on i686
Date: Thu, 15 Sep 2016 08:33:26 +0000
Message-ID: <18622.c247269012@nixpkgs.nixlore.dev>
In-Reply-To: <18622@nixpkgs.nixlore.dev>
References: <18622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18622#issuecomment-247269012
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the MongoDB configuration is switched to YAML as proposed in #18574, the engine could also be switched in `extraConfig` with `storage.engine`.
