From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Headers not linked from glibc-dev during buildFHSUserEnv
Date: Tue, 16 Apr 2019 21:44:51 +0000
Message-ID: <59745.c483855531@nixpkgs.nixlore.dev>
In-Reply-To: <59745@nixpkgs.nixlore.dev>
References: <59745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59745#issuecomment-483855531
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is intentional. Most Linux distros do not come with headers included by default. Perhaps we need something like "buildFHSDevEnv" or similar to handle this use case.
