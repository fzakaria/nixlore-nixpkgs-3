From: "kapralVV" <kapralVV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulties installing kdeApps_latest or kdeApps_stable
Date: Sat, 21 May 2016 20:43:49 +0000
Message-ID: <6899.c220799327@nixpkgs.nixlore.dev>
In-Reply-To: <6899@nixpkgs.nixlore.dev>
References: <6899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6899#issuecomment-220799327
X-GitHub-Login: kapralVV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 
I cannot install all kde5 applications. Seem the instruction does not work again 
I configured :
 environment.systemPackages = [ some packages ] ++ builtins.filter stdenv.lib.isDerivation (builtins.attrValues kdeApps_stable);

got an error: 
error: undefined variable ‘stdenv’

Could you please help me.
