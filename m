From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless sky: init at 0.9.4
Date: Sat, 10 Dec 2016 15:35:21 +0000
Message-ID: <21010.c266216400@nixpkgs.nixlore.dev>
In-Reply-To: <21010@nixpkgs.nixlore.dev>
References: <21010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21010#issuecomment-266216400
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn't actually pay attention to travis. But yeah if it doesn't build under OSX then put something like
```
    platforms = with platforms; allBut darwin;
```
in the `meta` section.
