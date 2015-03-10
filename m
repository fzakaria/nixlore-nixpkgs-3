From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update moderncv SHA
Date: Tue, 10 Mar 2015 20:50:47 +0000
Message-ID: <6747.c78145272@nixpkgs.nixlore.dev>
In-Reply-To: <6747@nixpkgs.nixlore.dev>
References: <6747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6747#issuecomment-78145272
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, apparently the upstream definition has changed back again... It now installs locally without any error message.

At this moment, the `moderntimeline` package fails. I'll wait until tomorrow to see if it too changes back to the original.

```
output path ‘/nix/store/rw04h4i99w8816y4ihjw7l7fhq33i3cr-moderntimeline.zip’ should have sha256 hash ‘0dxwybanj7qvbr69wgsllha1brq6qjsnjfff6nw4r3nijzvvh876’, instead has ‘0y2m0qd0izrfjcwrmf3nvzkqmrhkdhzbv29s4c0knksdnfgcchc8'
```
