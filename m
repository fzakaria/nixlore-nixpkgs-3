From: "paullucas" <paullucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore 3.5.0 -> 3.9.4
Date: Tue, 16 May 2017 06:33:19 +0000
Message-ID: <25816.c301688630@nixpkgs.nixlore.dev>
In-Reply-To: <25816@nixpkgs.nixlore.dev>
References: <25816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25816#issuecomment-301688630
X-GitHub-Login: paullucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've now added Git to buildInputs. New error message: 
```
Build succeeded.
	 0 Warning(s)
	 0 Error(s)

Time Elapsed 00:00:10.2000840
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./etc/EventStore.Rags.Tests/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./etc/EventStore.Documentation/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./etc/EventStore.UpgradeProjections/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Padmin/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.ClientAPI/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Projections.Core.Tests/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Transport.Http/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.TestClient/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.ClusterNode.Web/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Common/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Core/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.BufferManagement.Tests/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/esquery/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.ClusterNode/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Transport.Tcp/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Core.Tests/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Projections.Core/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.ClientAPI.Embedded/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.BufferManagement/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any of the parent directories): .git
Reverted ./src/EventStore.Common/Utils/VersionInfo.cs
```
