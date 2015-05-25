From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Added mwlib services
Date: Mon, 25 May 2015 19:15:58 +0000
Message-ID: <7992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7992
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple local usage:

```
mwlib = {
  nserve = {
    enable = true;
  };

  qserve = {
    enable = true;
  };
};
```

For MediaWiki:

```
  $wgCollectionMWServeURL = 'http://localhost:8899';
  $wgCollectionFormats = array(
    'rl' => 'PDF',
    'odf' => 'ODT',
  );

  $wgCollectionPortletFormats = array (
    'odf', 'rl'
  );
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7992
base-commit: fb49eaa55335f575c394150cc624b2504cff7011
