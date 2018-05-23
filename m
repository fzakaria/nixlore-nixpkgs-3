From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ksysguard desktop file does not have an Exec line
Date: Wed, 23 May 2018 09:43:46 +0000
Message-ID: <40916.c391287413@nixpkgs.nixlore.dev>
In-Reply-To: <40916@nixpkgs.nixlore.dev>
References: <40916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40916#issuecomment-391287413
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ksysguard``` and its corresponding ```.desktop``` file exists in two places which is clearly wrong:

 - ```plasma-workspace.bin```, and
 - ```ksysguard```

@adisbladis @bkchr
