From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura: weird non-deterministic corruption of larger meshes
Date: Tue, 23 Apr 2019 13:53:07 +0000
Message-ID: <59901.c485812291@nixpkgs.nixlore.dev>
In-Reply-To: <59901@nixpkgs.nixlore.dev>
References: <59901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59901#issuecomment-485812291
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really.  The numpy warnings come from this code:
 - https://github.com/Ultimaker/Uranium/blob/a441ac775f4bf488c554d476ad46b7781d75402e/UM/Mesh/MeshData.py#L432-L441
 - https://github.com/Ultimaker/Uranium/blob/a441ac775f4bf488c554d476ad46b7781d75402e/UM/Mesh/MeshData.py#L318-L335
