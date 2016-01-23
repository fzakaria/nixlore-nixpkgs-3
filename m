From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ati-drivers: Restore opengl & direct rendering
Date: Sat, 23 Jan 2016 08:56:52 +0000
Message-ID: <12508.c174162814@nixpkgs.nixlore.dev>
In-Reply-To: <12508@nixpkgs.nixlore.dev>
References: <12508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12508#issuecomment-174162814
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably forgot to mention that the patch also fixes a bug with sddm (related to qt 5 opengl) where you get a white screen due to opengl not functioning. And the up shot of it is that with this patch; users of ati-drivers should now be able to pull Plasma 5 into their environment, set sddm as the default dm and migrate to Plasma Workspaces 5 if they so choose.
