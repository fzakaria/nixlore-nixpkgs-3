From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow passing extra paths to non-python packages into python.buildEnv.
Date: Sun, 11 Sep 2016 10:55:11 +0000
Message-ID: <18273.c246174205@nixpkgs.nixlore.dev>
In-Reply-To: <18273@nixpkgs.nixlore.dev>
References: <18273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18273#issuecomment-246174205
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't sure either but with the current attempts to keep closure size small (for docker etc) I thought it might be easier for people to build explicit envs over having everything in `propagatedBuildInputs`
