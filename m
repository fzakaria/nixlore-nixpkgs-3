From: "paullucas" <paullucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore 3.5.0 -> 3.9.4
Date: Tue, 16 May 2017 01:19:14 +0000
Message-ID: <25816.c301648092@nixpkgs.nixlore.dev>
In-Reply-To: <25816@nixpkgs.nixlore.dev>
References: <25816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25816#issuecomment-301648092
X-GitHub-Login: paullucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be working, but I did notice errors from the build.sh script. This is why I added git as a dependency (which may not have been necessary). Are the following errors expected?
```
Build succeeded.
	 0 Warning(s)
	 0 Error(s)

Time Elapsed 00:00:08.9089820
./build.sh: line 95: git: command not found
Reverted ./etc/EventStore.Rags.Tests/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./etc/EventStore.Documentation/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./etc/EventStore.UpgradeProjections/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.Padmin/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.ClientAPI/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.Projections.Core.Tests/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.Transport.Http/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.TestClient/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.ClusterNode.Web/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.Common/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.Core/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.BufferManagement.Tests/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/esquery/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.ClusterNode/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.Transport.Tcp/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.Core.Tests/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.Projections.Core/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.ClientAPI.Embedded/Properties/AssemblyInfo.cs
./build.sh: line 95: git: command not found
Reverted ./src/EventStore.BufferManagement/Properties/AssemblyInfo.cs
./build.sh: line 105: git: command not found
Reverted ./src/EventStore.Common/Utils/VersionInfo.cs
```
