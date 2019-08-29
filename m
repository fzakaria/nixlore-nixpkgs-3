From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-viewer: remove unused packages
Date: Thu, 29 Aug 2019 13:32:47 +0000
Message-ID: <67177.c526186763@nixpkgs.nixlore.dev>
In-Reply-To: <67177@nixpkgs.nixlore.dev>
References: <67177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67177#issuecomment-526186763
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin 
```
  nativeBuildInputs = [ pkgconfig intltool vala gobject-introspection ];
  buildInputs = [ libcap_ng libvirt libxml2 gobject-introspection ];
```
gobject-introspection - dublicate
