From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: prefix PATH rather than replacing
Date: Mon, 27 May 2019 20:15:58 +0000
Message-ID: <61839.r242382064@nixpkgs.nixlore.dev>
In-Reply-To: <61839@nixpkgs.nixlore.dev>
References: <61839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61839#pullrequestreview-242382064
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for my delayed response.

Fortunately there was another PR (https://github.com/NixOS/nixpkgs/pull/62040) in the meantime which modifies `buildFHSUserEnv` in the same way and is merged now :)

This means that it will now also work with `buildFHSUserEnv` and there is no reason not to merge it :tada:. Thanks again for the PR :)

Reviewed-by: primeos <primeos@users.noreply.github.com>
