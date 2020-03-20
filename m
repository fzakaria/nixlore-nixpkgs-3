From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Fri, 20 Mar 2020 10:36:32 +0000
Message-ID: <81626.c601632378@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-601632378
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like screen recording no longer works:

https://gitlab.gnome.org/GNOME/gnome-shell/issues/2450

Previously:

![Screenshot from 2020-03-20 11-34-49](https://user-images.githubusercontent.com/705123/77156086-efdf7e80-6a9e-11ea-803c-d4a391c25dfe.png)

Now:

![Screenshot from 2020-03-20 11-36-14](https://user-images.githubusercontent.com/705123/77156141-0a195c80-6a9f-11ea-9454-a3eca27c50e5.png)

**Edit:** we were importing GStreamer 0.10 and it worked previously because the correct one was propagated by `cogl` via `clutter`.
