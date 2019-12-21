From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=9A=A8_New_commits_are_not_being_built_by_Hydra,_and_?= =?utf-8?q?channels_updates_are_stopped_due_to_a_down_database_server._?= =?utf-8?q?=F0=9F=9A=A8?=
Date: Sat, 21 Dec 2019 00:47:51 +0000
Message-ID: <76106.c568135826@nixpkgs.nixlore.dev>
In-Reply-To: <76106@nixpkgs.nixlore.dev>
References: <76106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76106#issuecomment-568135826
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're back! 

![https://status.nixos.org/grafana/d/MJw9PcAiz/hydra-jobs?orgId=1&from=1576888500000&to=1576889100000](https://user-images.githubusercontent.com/76716/71300215-c78d9a00-2360-11ea-9ec4-1bfe1d33dea1.png)

I'm closing this issue. We will be getting a new machine for the database within the next week, to address the next impending-doom problem:

```
[root@chef:~]# df -ha /data
Filesystem      Size  Used Avail Use% Mounted on
/dev/md127      439G  426G   14G  97% /data
```
