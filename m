From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ddclient extraConfig variable
Date: Sun, 30 Sep 2018 03:03:09 +0000
Message-ID: <39092.c425690362@nixpkgs.nixlore.dev>
In-Reply-To: <39092@nixpkgs.nixlore.dev>
References: <39092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39092#issuecomment-425690362
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation suggest multiple hosts can be separated in this manner:
```
For example:                                                                                                        
  protocol=hammernode1, \                                                                                           
  login=my-hn-login, password=my-hn-password  myhost.hn.org                                                         
  login=my-login, password=my-password  myhost.dyndns.org,my2nd.dyndns.org      
specifies two host definitions.
```
I use the configFile approach when the config gets too complicated. I have no issues with this PR.
