From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: init at 19.1.0
Date: Sat, 12 Jan 2019 16:07:26 +0000
Message-ID: <53839.c453759147@nixpkgs.nixlore.dev>
In-Reply-To: <53839@nixpkgs.nixlore.dev>
References: <53839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53839#issuecomment-453759147
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my last commit 355f8d8, I added extra wrappers to `$out/bin`, for all executables in `$out/opt/chemaxon/marvinsuite`, so:

```bash
bin/cxcalc
bin/cxtrain
bin/evaluate
bin/molconvert
bin/msketch
bin/mview
LicenseManager
MarvinSketch
MarvinView
```

I also created a desktop config file for the ChemAxon License Manager.
