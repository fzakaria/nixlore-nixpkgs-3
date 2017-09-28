From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: remove references to gcc
Date: Thu, 28 Sep 2017 07:46:47 +0000
Message-ID: <29892.c332756208@nixpkgs.nixlore.dev>
In-Reply-To: <29892@nixpkgs.nixlore.dev>
References: <29892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29892#issuecomment-332756208
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shajra This looks good, but please move `removeReferencesTo` into `nativeBuildInputs` and adhere to the common formatting style here:
```
postInstall = ''
  …code…
'';
