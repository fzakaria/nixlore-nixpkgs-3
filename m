From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge performance regression in NixOS evaluation
Date: Tue, 28 Jul 2015 07:59:48 +0000
Message-ID: <8152.c125491013@nixpkgs.nixlore.dev>
In-Reply-To: <8152@nixpkgs.nixlore.dev>
References: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-125491013
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plot of evaluation time of my system configuration since 14.12:
![user-time](https://cloud.githubusercontent.com/assets/1148549/8928438/c341d9aa-351e-11e5-8ea5-e67e72d9302d.png)

Number of values allocated during evaluation (less noisy, but pretty well correlated):
![values](https://cloud.githubusercontent.com/assets/1148549/8928445/ca85c668-351e-11e5-9b5c-072eebb84060.png)

The main events appear to have been KDE and module system changes.

(Edit: plot against commit time rather than author time.)
