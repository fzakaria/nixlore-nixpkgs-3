From: "Matoking" <Matoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Wed, 17 Jul 2019 15:44:19 +0000
Message-ID: <64705.c512337472@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-512337472
X-GitHub-Login: Matoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse 

Hi, I received your appinfo.vdf and made another commit to the branch at Matoking/protontricks@1f25ec0.

Third time's hopefully the charm, but if that still doesn't work, could you check your Steam configuration file at `~/.steam/root/config/config.vdf`, find the section named `CompatToolMapping` or `ToolMapping` and check what `name` entries you can find under it. For example, I have these entries in my own file:
```
"0"
{
    "name"		"proton_42"
    "config"		""
    "Priority"		"75"
}
"2147483652"
{
    "name"		"proton_316_beta"
    "config"		""
    "Priority"		"250"
}
"2147483653"
{
    "name"		"proton_316_beta"
    "config"		""
    "Priority"		"250"
}
"258180"
{
    "name"		"proton_37"
    "config"		""
    "Priority"		"250"
}
```
