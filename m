From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update IPython to 3.1.0
Date: Thu, 16 Apr 2015 16:10:42 +0000
Message-ID: <7380.c93774184@nixpkgs.nixlore.dev>
In-Reply-To: <7380@nixpkgs.nixlore.dev>
References: <7380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7380#issuecomment-93774184
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir: IMHO, yes, that's preferable.

And +1 if you would explain (in the commit message) why jsonschema is added. Is it a new dependency, or is it actually also required for our current ipython version, but the notebook thingy doesn't actually work right now? If the latter, even the ipython commit should be split in two; one bugfix (adding jsonschema) and one feature (update package).

Sorry, I'm a git log freak :-)
