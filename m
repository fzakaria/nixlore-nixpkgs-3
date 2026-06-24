From: "prasannavl" <prasannavl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Wed, 24 Jun 2026 11:31:47 +0000
Message-ID: <68489.c4788769060@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-4788769060
X-GitHub-Login: prasannavl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VictorEngmarkHexagon, it's a POST only API, just leaving it here for ref. 

```
curl -X POST https://api.beacondb.net/v1/geolocate \
  -H "Content-Type: application/json" \
  -H "User-Agent: MyTestClient/1.0" \
  -d '{"considerIp": true}'
```
