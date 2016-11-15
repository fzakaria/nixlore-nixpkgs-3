From: "guillaumekoenig" <guillaumekoenig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix geolocation feature
Date: Tue, 15 Nov 2016 20:08:26 +0000
Message-ID: <20425.c260752683@nixpkgs.nixlore.dev>
In-Reply-To: <20425@nixpkgs.nixlore.dev>
References: <20425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20425#issuecomment-260752683
X-GitHub-Login: guillaumekoenig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point taken. The key in chromium's expression you mention does work for performing geolocation with google API : 

```
curl -X POST -H 'Content-Length: 0' 'https://www.googleapis.com/geolocation/v1/geolocate?key=AIzaSyD...'
{
 "location": {
  "lat": 48...
```

Would you agree reusing that key ?
