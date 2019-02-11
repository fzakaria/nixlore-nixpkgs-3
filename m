From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-bin: init at 3.3.0.1492
Date: Mon, 11 Feb 2019 10:24:23 +0000
Message-ID: <55558.c462278564@nixpkgs.nixlore.dev>
In-Reply-To: <55558@nixpkgs.nixlore.dev>
References: <55558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55558#issuecomment-462278564
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~also issue on linux :(~~
```
[nix-shell:~]$ sonar-scanner -h
/nix/store/xgs83qivcnl370wdypbazj0zw9bls51j-sonar-scanner-bin-3.3.0.1492/bin/sonar-scanner: line 59: /nix/store/xgs83qivcnl370wdypbazj0zw9bls51j-sonar-scanner-bin-3.3.0.1492/jre/bin/java: No such file or directory
```

~~though its there... i guess because that server is a bit stricter~~

```
[nix-shell:~]$ ls -lah /nix/store/xgs83qivcnl370wdypbazj0zw9bls51j-sonar-scanner-bin-3.3.0.1492/jre/bin/java
-r-xr-xr-x 2 root root 7.6K Jan  1  1970 /nix/store/xgs83qivcnl370wdypbazj0zw9bls51j-sonar-scanner-bin-3.3.0.1492/jre/bin/java
```

not using the shipped jre anymore
