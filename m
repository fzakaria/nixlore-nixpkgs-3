From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: Make it possible to disable running resolvconf in an activation script.
Date: Fri, 03 Jul 2015 16:16:20 +0000
Message-ID: <8606.c118385713@nixpkgs.nixlore.dev>
In-Reply-To: <8606@nixpkgs.nixlore.dev>
References: <8606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8606#issuecomment-118385713
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do, by setting `networking.runResolvconfAtActivation = false;` in resolved. Did you miss that line?
