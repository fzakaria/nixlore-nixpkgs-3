From: "99linesofcode" <99linesofcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Fri, 30 Aug 2024 08:46:38 +0000
Message-ID: <68489.c2320523312@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-2320523312
X-GitHub-Login: 99linesofcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, I've been using beacondb for a while with the following config:
> 
> ```
> {
>   services.geoclue2.geoProviderUrl = "https://beacondb.net/v1/geolocate";
> }
> ```

Yeah that's what I settled on yesterday as well. It's important to note however that beacondb is still in it's infancy and the developer is working on scaling it. This URL actually points to his home server, not the VPS he is in the process of setting up. 

See: https://codeberg.org/beacondb/beacondb/issues/5#issuecomment-2182940 for more info on this.
