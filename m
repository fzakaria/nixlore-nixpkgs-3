From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.20.2 -> 1.20.4
Date: Sat, 12 Oct 2019 02:45:40 +0000
Message-ID: <71011.c541276417@nixpkgs.nixlore.dev>
In-Reply-To: <71011@nixpkgs.nixlore.dev>
References: <71011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71011#issuecomment-541276417
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think from 
* https://developer.gnome.org/NetworkManager/stable/nmcli.html `Secret Agent`

```
nmcli agent { secret | polkit | all }

Run nmcli as a NetworkManager secret agent, or polkit agent.
```

Is what this is, and I don't have any reason to believe it would interfere with GNOME's agent.
